require "uber/callable"

module Uber
  class Option
    def self.[](value, options={}) # TODO: instance_exec: true
      if value.is_a?(Proc)
        return value unless options[:instance_exec]
        wrapper = ->(context, *args) { context.instance_exec(*args, &value) }
      elsif value.is_a?(Uber::Callable)
        return value
      elsif value.is_a?(Symbol)
        wrapper = ->(context, *args){ context.send(value, *args) }
      else
        return ->(*) { value }
      end

      wrapper.ruby2_keywords if wrapper.respond_to?(:ruby2_keywords)
      wrapper
    end
  end
end
